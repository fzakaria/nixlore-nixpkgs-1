From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware video driver crashes loading GLX if 3D acceleration is on after upgrading to 24.11
Date: Mon, 09 Dec 2024 16:57:00 +0000
Message-ID: <362294.c2528733693@nixpkgs.nixlore.dev>
In-Reply-To: <362294@nixpkgs.nixlore.dev>
References: <362294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362294#issuecomment-2528733693
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should be there, just reordered. This points to a bug on vmware's side (their dx12 engine is buggy) but they wouldn't change the default for me.
