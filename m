From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Thu, 03 Oct 2024 13:43:46 +0000
Message-ID: <345758.c2391463099@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2391463099
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing what @MathiasSven suggests seems like the best option until something about the situation changes. Source unavailability, while certainly not a *major* issue, is a serious problem and using a mirror would be an immediate band-aid for that.

If the package were to break due to dependency changes in the future and the maintainers didn't want to vendor a fix, the package would then be marked as broken and could be removed (probably in accordance with RFC180 at that point). I don't expect that to happen any time soon though.

If a new upstream appears, we can simply switch to that and make ryujinx an alias for it if it's under a different name.
