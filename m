From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Sat, 17 Aug 2024 23:11:51 +0000
Message-ID: <299622.c2295022373@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2295022373
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #318614 is merged, you could rebase on it and use the `cmakeDefaultFlags` style mentioned in https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2214801613?
