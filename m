From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwitalk: init at 0.5.1
Date: Thu, 04 Jan 2024 23:44:04 +0000
Message-ID: <269182.c1877913060@nixpkgs.nixlore.dev>
In-Reply-To: <269182@nixpkgs.nixlore.dev>
References: <269182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269182#issuecomment-1877913060
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin versions don't currently build since the build input `libayatana-appindicator` does not support darwin. Likely it is a platform-specific input and is not at all needed on darwin, but this I think is for a darwinista figure out and test.

LGTM, thank you!
