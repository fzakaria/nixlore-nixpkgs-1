From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron_bin variants still have issues finding lib*GL
Date: Mon, 11 Dec 2023 10:55:17 +0000
Message-ID: <272912.c1849826511@nixpkgs.nixlore.dev>
In-Reply-To: <272912@nixpkgs.nixlore.dev>
References: <272912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272912#issuecomment-1849826511
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note what @lilyinstarlight wrote on the issues/PRs linked above:

> It was working by accident before, because cairo lib pulled in libEGL so dlopen didn't need to search rpath when called in libGLESv2. The fix should be to add the rpath to the libGLESv2 lib in the chromium-unwrapped derivation postFixup rather than on the chromium executable itself. I'm preparing a PR now
