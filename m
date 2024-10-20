From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpclient refers to /usr/bin/gpservice
Date: Sun, 20 Oct 2024 23:49:29 +0000
Message-ID: <350111.c2425297411@nixpkgs.nixlore.dev>
In-Reply-To: <350111@nixpkgs.nixlore.dev>
References: <350111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350111#issuecomment-2425297411
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, I finally found in the release notes:

> Legacy package globalprotect-openconnect 1.x and related module globalprotect-vpn were dropped. Two new packages gpauth and gpclient from the 2.x version of the GlobalProtect-openconnect project are added in its place. The GUI components related to the project are non-free and not packaged.

I guess that might be why `services.globalprotect` was dropped. Is there any information here what happened? Did they recently change there license or something?

I found the magical incarnation of the gpclient command line that appears to work.
