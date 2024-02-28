From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Wed, 28 Feb 2024 14:08:35 +0000
Message-ID: <284996.c1969062432@nixpkgs.nixlore.dev>
In-Reply-To: <284996@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#issuecomment-1969062432
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some further investigation with `appimage-run` and the appimage used in the package, it seems to be a problem with `LD_LIBRARY_PATH`.

I can run ondsel with no problems by calling the binary directly instead of the generated `AppRun` script. To further investigate this can be reproduced by setting ` export APPIMAGE_DEBUG_EXEC=bash` and then run `appimage-run Ondsel_ES_2024.1.0.35694-Linux-x86_64.AppImage`
