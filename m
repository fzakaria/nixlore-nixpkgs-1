From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Tue, 24 Dec 2024 11:29:54 +0000
Message-ID: <365428.c2561018447@nixpkgs.nixlore.dev>
In-Reply-To: <365428@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-2561018447
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would allow us to test that the update of both together works well with the update script.

Thank you for your suggestion! However, the update script has never worked. Initially, the script's author suggested splitting the package -- which we did and which led to problems. Now we (re-)merge it in order for a new update script to work properly. 

So it would be great if you could merge it as is so that we can work on the new update script which updates both components simultaneously in one package.
