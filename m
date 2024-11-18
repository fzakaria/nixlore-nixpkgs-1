From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `imhex`: EGL: Library not found
Date: Mon, 18 Nov 2024 23:02:56 +0000
Message-ID: <356975.c2484321328@nixpkgs.nixlore.dev>
In-Reply-To: <356975@nixpkgs.nixlore.dev>
References: <356975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356975#issuecomment-2484321328
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#354761 this seems to be the culprit, setting the vulkan variable seems to force it to use vulkan which I don't have enabled, and it doesn't fallback to EGL,
