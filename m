From: "Damianu" <Damianu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Tue, 29 Oct 2024 14:34:39 +0000
Message-ID: <285941.c2444452262@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2444452262
X-GitHub-Login: Damianu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think saying "Just use GDScript" to someone asking about packaging mono version is kinda funny...
As I said previosuly, I really hope that at some point we'll get godot4-mono in nixpkgs as C# is a popular language in game development, and not including variant of package seems weird(Especially when previous version of the engine has mono version packaged). 
To me arguing if it should be included or if its needed is kinda like saying "Just use python" when someone asks for nodeJS.

However for now I am fine using my flake based on official binary - it does the job for me.
