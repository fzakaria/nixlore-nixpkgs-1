From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious settings are not applied
Date: Mon, 01 Jan 2024 16:10:48 +0000
Message-ID: <277359.c1873384952@nixpkgs.nixlore.dev>
In-Reply-To: <277359@nixpkgs.nixlore.dev>
References: <277359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277359#issuecomment-1873384952
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Yes, the setings are there
```

INVIDIOUS_CONFIG={
  "hmac_key": "<REDACTED>",
  "captions": [
    "Danish",
    "English",
    "English (auto-generated)"
  ],
  "check_tables": true,
  "db": {
    "dbname": "invidious",
    "host": "",
    "password": "",
    "port": 5432,
    "user": "invidious"
  },
  "default_user_preferences": {
    "locale": "da",
    "region": "DK"
  },
  "host_binding": "0.0.0.0",
  "port": 3000
}
```
But they are not in a compact form as all the others, they are nicely formatted like above, idk if that plays a role or not
