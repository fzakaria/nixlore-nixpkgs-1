From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.tensorflow
Date: Sun, 05 May 2024 18:53:35 +0000
Message-ID: <305827.c2094911686@nixpkgs.nixlore.dev>
In-Reply-To: <305827@nixpkgs.nixlore.dev>
References: <305827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305827#issuecomment-2094911686
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has the same issue as #303325, where distutils has been removed from python 3.12, and we're waiting on upstream to remove their usages of it to fix this error. There's a tracking issue on tensorflow's repo here to follow progress: https://github.com/tensorflow/tensorflow/issues/58073
