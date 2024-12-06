From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adjustor: init at 3.6.1
Date: Fri, 06 Dec 2024 11:29:16 +0000
Message-ID: <347279.c2522958416@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279#issuecomment-2522958416
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still need to add an option to enable adjustor from `services.handheld-daemon`, plus I also noticed some weirdness with ppd emulation.

Iirc power profiles would only apply when you changed the tdp, as well as some errors showing up.
