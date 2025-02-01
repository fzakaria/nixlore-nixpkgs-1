From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.fontmake
Date: Sat, 01 Feb 2025 15:47:30 +0000
Message-ID: <376534.c2629002120@nixpkgs.nixlore.dev>
In-Reply-To: <376534@nixpkgs.nixlore.dev>
References: <376534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376534#issuecomment-2629002120
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be because fontmake depends on FontTools 4.54, but FontTools has been updated in Nixpkgs to version 4.55, changing the test output. Upstream has adapted to this (https://github.com/googlefonts/fontmake/commit/ca96d25faa67638930ddc7f9bd1ab218a76caf22) but fontmake hasn't released a version including that commit yet.
