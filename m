From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Tue, 26 Mar 2024 17:18:22 +0000
Message-ID: <296679.c2021036471@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2021036471
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running locally (with the `...` fix) I am getting:

```
       Failed assertions:
       - Exactly one of users.users.ocis.isSystemUser and users.users.ocis.isNormalUser must be set.
       ```
