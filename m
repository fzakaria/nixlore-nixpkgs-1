From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd (tests timeout)
Date: Tue, 11 Jun 2024 16:27:12 +0000
Message-ID: <299111.c2161168563@nixpkgs.nixlore.dev>
In-Reply-To: <299111@nixpkgs.nixlore.dev>
References: <299111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299111#issuecomment-2161168563
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built-it real quick on my system, seems to not be stuck in the tests anymore. Tracking nixos-unstable

```
  # Finger print auth
  services.fprintd = {
    enable = true;
  };
```

Before this would get stuck in testing, as described in the issue.
