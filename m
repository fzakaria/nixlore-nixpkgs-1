From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: Add localRootDir to ReadWritePaths
Date: Mon, 08 Apr 2024 12:57:48 +0000
Message-ID: <298892.c2042691760@nixpkgs.nixlore.dev>
In-Reply-To: <298892@nixpkgs.nixlore.dev>
References: <298892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298892#issuecomment-2042691760
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
        ReadWritePaths = lib.mkIf (cfg.storage.storageType == "local") [ cfg.storage.localRootDir ];
```
