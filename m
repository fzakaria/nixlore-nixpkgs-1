From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sat, 04 May 2024 16:49:55 +0000
Message-ID: <306216.c2094298819@nixpkgs.nixlore.dev>
In-Reply-To: <306216@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#issuecomment-2094298819
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built and tested, launches fine on linux-x86-64 (msi GF75 thin) once the ec-sys kernel module is actually loaded. However, most options are pretty much locked to something with no way to edit them, with the exception of fan curves. Whether that is due to my extensive customization on tlp, acpi and similar i have not yet fully tested.

It seams to be an [upstream issue](https://github.com/dmitry-s93/MControlCenter/issues/161), someone else reported the same problems for the same model which apparently is not fully supported.

For me the battery options are working correctly, it might be a problem related to `tlp` in your case (as you suggested).
