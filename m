From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: don't pass -march to swiftc
Date: Mon, 18 Mar 2024 10:48:18 +0000
Message-ID: <296082.c2003578574@nixpkgs.nixlore.dev>
In-Reply-To: <296082@nixpkgs.nixlore.dev>
References: <296082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296082#issuecomment-2003578574
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this needs to be propagated to downstream packages using Swift, for example https://github.com/NixOS/nixpkgs/pull/296878.
