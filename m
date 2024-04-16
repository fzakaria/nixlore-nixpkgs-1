From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mo: init at 3.5.0
Date: Tue, 16 Apr 2024 19:19:57 +0000
Message-ID: <304534.r2004436029@nixpkgs.nixlore.dev>
In-Reply-To: <304534@nixpkgs.nixlore.dev>
References: <304534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304534#pullrequestreview-2004436029
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm.

```sh
1 package built:
mo

echo "HELLO {{MOOSTACHE}}" | MOOSTACHE="frank" ./results/mo/bin/mo
HELLO frank
```

Reviewed-by: marcusramberg <marcusramberg@users.noreply.github.com>
