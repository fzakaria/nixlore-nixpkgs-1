From: "cafrays" <cafrays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Step-CA systemd is using wrong user
Date: Fri, 06 Dec 2024 16:01:45 +0000
Message-ID: <359076.c2523578370@nixpkgs.nixlore.dev>
In-Reply-To: <359076@nixpkgs.nixlore.dev>
References: <359076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359076#issuecomment-2523578370
X-GitHub-Login: cafrays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay manually adding step-ca user to my config and changing ownership of the .step folder to it seem to have done the trick. Thank you for the support!
