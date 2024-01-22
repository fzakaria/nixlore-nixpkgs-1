From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lokinet useLocally messes up DNS
Date: Mon, 22 Jan 2024 21:16:10 +0000
Message-ID: <275512.c1904831673@nixpkgs.nixlore.dev>
In-Reply-To: <275512@nixpkgs.nixlore.dev>
References: <275512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275512#issuecomment-1904831673
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the NixOS options documentation
```
services.lokinet.settings.dns.upstream
           Upstream resolver(s) to use as fallback for non-loki addresses.
           Multiple values accepted.
```

Though under Additional information of my bug report,  I remarked that fallback resolvers appear to be ignored.
