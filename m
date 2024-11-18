From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.xiaomi_miot: 0.7.21 -> 0.7.23
Date: Mon, 18 Nov 2024 16:30:56 +0000
Message-ID: <356947.r2443140227@nixpkgs.nixlore.dev>
In-Reply-To: <356947@nixpkgs.nixlore.dev>
References: <356947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356947#pullrequestreview-2443140227
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `propagatedBuildInputs` and rename to `dependencies`.

```json
  "requirements": [
    "construct>=2.10.68",
    "python-miio>=0.5.12",
    "micloud>=0.5"
  ],
```
