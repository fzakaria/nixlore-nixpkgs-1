From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 4.14.9 -> 4.14.12
Date: Fri, 02 Feb 2024 02:07:43 +0000
Message-ID: <285603.c1922660403@nixpkgs.nixlore.dev>
In-Reply-To: <285603@nixpkgs.nixlore.dev>
References: <285603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285603#issuecomment-1922660403
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's using some deprecated API in https://github.com/desktop-app/lib_webrtc.

I guess we should notify upstream, and either patch it or tweak some compile flags? I think this would be the natural replacement: https://developer.apple.com/documentation/avfoundation/avcapturedevicediscoverysession/2361539-discoverysessionwithdevicetypes
