From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Tue, 10 Jun 2025 03:13:04 +0000
Message-ID: <410844.c2957557892@nixpkgs.nixlore.dev>
In-Reply-To: <410844@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2957557892
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @daspk04 do you have time/methods to contact upstream otb to adotp this patch. I would prefer to use fetchpatch from upstream adopted commit. I am not familiar with otb and do not have a gitlab account to contact upstream.

@qbisi I have reported the issue [upstream](https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/issues/2484), however I would suggest to add the link to the issue in the comment. However we can merge this PR first then during the next release for OTB (10.0.0) I can remove those if they are already added to upstream at that time.
