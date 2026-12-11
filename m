From: "tasokait" <tasokait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Fri, 11 Dec 2026 18:45:39 +0000
Message-ID: <509289.c7631063929@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289#issuecomment-7631063929
X-GitHub-Login: tasokait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just for fun and also a heads up, look at that diff XD
https://github.com/user-attachments/assets/8d11bf02-a3b8-46bf-84ba-37a94afb3303

so there is still some TODOs, mostly error handling.
then there is a small mitigation for NVIDIA legacy drivers, some people with old cards, get the log of driver refusing  as driver falsely saying out VRAM.
then I like to change how the package is running, with what I know from Wine, Wine is experimenting with moving services to session 0, which also have broke the package properly running on multiple proton builds, so it is better to move running it from services, to prevent running problems in the future.
and then there is already discussed implementation of packaging into .run files.

then it would be ready for release.
