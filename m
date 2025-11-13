From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 13 Nov 2025 15:02:06 +0000
Message-ID: <347353.c3528217946@nixpkgs.nixlore.dev>
In-Reply-To: <347353@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#issuecomment-3528217946
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.linkwarden = {
  enable = true;
  secretFiles.NEXTAUTH_SECRET = '/path/to/file';
};
```
The file should contain the randomly generated secret
