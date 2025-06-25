From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: drop
Date: Wed, 25 Jun 2025 15:31:59 +0000
Message-ID: <419909.r2958674728@nixpkgs.nixlore.dev>
In-Reply-To: <419909@nixpkgs.nixlore.dev>
References: <419909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419909#pullrequestreview-2958674728
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> responsively-app has been unmaintained upsteam since January 2025.

It's even worse. This package ships a vendored `electron_27`[^1], a version of electron that went EOL more than a year ago (2024-Apr-16)[^2].

[^1]: https://github.com/responsively-org/responsively-app/blob/v1.16.0/desktop-app/package.json#L146
[^2]: https://www.electronjs.org/docs/latest/tutorial/electron-timelines

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
