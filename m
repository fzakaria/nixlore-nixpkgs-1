From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice: typo fixes, remove top level `with lib;`
Date: Wed, 10 Jul 2024 07:28:09 +0000
Message-ID: <326047.r2168261477@nixpkgs.nixlore.dev>
In-Reply-To: <326047@nixpkgs.nixlore.dev>
References: <326047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326047#pullrequestreview-2168261477
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you have touched this module already, could you remove the `with lib;` at the top level and prepend the affected components with `lib.` in a separate commit?
