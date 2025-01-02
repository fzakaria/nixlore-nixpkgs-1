From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] box2d: 2.4.2 -> 3.1.0
Date: Thu, 02 Jan 2025 11:58:47 +0000
Message-ID: <340470.c2567667547@nixpkgs.nixlore.dev>
In-Reply-To: <340470@nixpkgs.nixlore.dev>
References: <340470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340470#issuecomment-2567667547
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `-Werror=unused-result`

For future reference, you could have also passed `-Wno-error=unused-result` to the cc-wrapper or `CMAKE_CXX_FLAGS`

> directory structure

Seems like they only recovered the `install` statement after the release: https://github.com/erincatto/box2d/pull/783/files#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL69-R75
