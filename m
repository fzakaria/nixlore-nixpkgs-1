From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton10-1 -> GE-Proton10-2
Date: Mon, 19 May 2025 13:21:22 +0000
Message-ID: <408697.r2850754235@nixpkgs.nixlore.dev>
In-Reply-To: <408697@nixpkgs.nixlore.dev>
References: <408697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408697#pullrequestreview-2850754235
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did some testing, no issues so far.

The mouse issue was caused by mouse acceleration (which is not used with the X11 drv). This version has a patch for this, so mouse input with the Wayland drv is now on par with the X11 driver.

Reviewed-by: Gliczy <Gliczy@users.noreply.github.com>
