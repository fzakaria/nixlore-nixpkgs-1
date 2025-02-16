From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: revert to electron_33
Date: Sun, 16 Feb 2025 05:02:54 +0000
Message-ID: <380991.c2661247479@nixpkgs.nixlore.dev>
In-Reply-To: <380991@nixpkgs.nixlore.dev>
References: <380991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380991#issuecomment-2661247479
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still should be merged for now as #380429 is still an issue with binary builds for electron, and probably should be changed to specifically use `-source` version with a comment on it explaining why
