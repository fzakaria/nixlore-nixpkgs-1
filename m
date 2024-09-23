From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: 6.0.1 -> 6.1.0
Date: Mon, 23 Sep 2024 02:31:31 +0000
Message-ID: <343717.c2367132432@nixpkgs.nixlore.dev>
In-Reply-To: <343717@nixpkgs.nixlore.dev>
References: <343717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343717#issuecomment-2367132432
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: builder for '/nix/store/9cbkvnwpg3zw8pcvr4wlhd8wapm0dh5w-source.drv' failed wi
th exit code 1;
       last 7 log lines:
       > exporting https://github.com/moonlight-stream/moonlight-qt.git (rev v6.1.0)
into /nix/store/8njhghs1bkpcr57pkf0wisbp3pv3w86z-source
       > Initialized empty Git repository in /nix/store/8njhghs1bkpcr57pkf0wisbp3pv3w
86z-source/.git/
       > fatal: unable to access 'https://github.com/moonlight-stream/moonlight-qt.gi
t/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/moonlight-stream/moonlight-qt.gi
t/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/moonlight-stream/moonlight-qt.gi
t/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/moonlight-stream/moonlight-qt.gi
t/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > Unable to checkout refs/tags/v6.1.0 from https://github.com/moonlight-stream
/moonlight-qt.git.
       For full logs, run 'nix-store -l /nix/store/9cbkvnwpg3zw8pcvr4wlhd8wapm0dh5w-s
ource.drv'.
error: 1 dependencies of derivation '/nix/store/z8168v1g4zn94jbwspffw3p138gd5fab-moon
light-qt-6.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hmd20val5rw3cpc5f8ds5nzikqdbl590-revi
ew-shell.drv' failed to build

I got the above errors, but it may be caused by my local environment. I hope you don't mind the previous result of nixpkgs-review. (I will investigate the reason.)
