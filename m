From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 12:22:50 +0000
Message-ID: <346968.c2399697047@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2399697047
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s not good. The linker is crashing building libiconv. Does it happen every time? What architecture?
