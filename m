From: "tdavidcl" <tdavidcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Tue, 10 Dec 2024 23:08:36 +0000
Message-ID: <360893.c2533167691@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2533167691
X-GitHub-Login: tdavidcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tdavidcl, could you try to remove the entire `postFixup` section and run again on the generic/nvidia backend? If that works, I guess the `wrapProgram` is not needed anymore.

Yeah it works with or without the postfixup for the generic backend on Nvidia hardware since no flags affect the behavior on nvidia.
