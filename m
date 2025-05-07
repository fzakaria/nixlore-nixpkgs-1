From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 4.2.0 -> 4.2.3
Date: Wed, 07 May 2025 21:37:24 +0000
Message-ID: <398742.c2860451832@nixpkgs.nixlore.dev>
In-Reply-To: <398742@nixpkgs.nixlore.dev>
References: <398742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398742#issuecomment-2860451832
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3. What is the preferred syntax?
```
meta = {
    description = "Apple Filing Protocol Server";
    homepage = "https://netatalk.io/";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ jcumming ];
};
```
