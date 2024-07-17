From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Packages too important to be orphaned
Date: Wed, 17 Jul 2024 02:36:30 +0000
Message-ID: <327779.c2232233786@nixpkgs.nixlore.dev>
In-Reply-To: <327779@nixpkgs.nixlore.dev>
References: <327779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327779#issuecomment-2232233786
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest this command to retrieve all packages without maintainers
```bash
grep -rP "maintainers\s*=\s*(with\s*(lib.)?maintainers;)?\s*\[\s*\]\s*;" .
```

[see the full list (2744)](https://gist.github.com/Sigmanificient/ce6df62b53a71741d7ece0e049a72541)
