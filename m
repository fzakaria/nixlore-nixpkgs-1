From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Sun, 18 Aug 2024 21:09:46 +0000
Message-ID: <299622.c2295390904@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2295390904
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that #318614 is merged, you could rebase it and use the `cmakeDefaultFlags` style mentioned in [#318614 (comment)](https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2214801613)?

The purpose and implementation of the `cmakeDefaultFlags` changes would differ entirely from this PR. I prefer to implement them in a new PR and preserve the discussions here.
