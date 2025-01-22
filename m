From: "reactorhype" <reactorhype@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Wed, 22 Jan 2025 21:47:04 +0000
Message-ID: <370468.c2608337548@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2608337548
X-GitHub-Login: reactorhype
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with this `config.yaml`:
```
dataRoot: /home/reactorhype/.sillytavern
cookieSecret: 111
whitelistMode: false
```

When I navigate to `localhost:8000`, it shows nothing except the loading spinner and an error:
```
Settings could not be loaded after multiple attempts. Please try again later.
```
I also had a similar result with the default `config.yaml`.
