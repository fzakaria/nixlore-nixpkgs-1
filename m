From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Sat, 15 Nov 2025 17:51:02 +0000
Message-ID: <366109.c3536720672@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-3536720672
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the commit https://github.com/NixOS/nixpkgs/pull/461949/commits/df483ccf9f70775c83ecfe58fd736b362d611f42 in https://github.com/NixOS/nixpkgs/pull/461949, `libcuda.so` is present now too.

Note that this PR depends on https://github.com/NixOS/nixpkgs/pull/461871
