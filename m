From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Thu, 27 Feb 2025 19:53:50 +0000
Message-ID: <383904.c2688976990@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2688976990
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just gave it a whirl:

```
# nc -v 127.0.0.1 1234 
localhost [127.0.0.1] 1234 (search-agent): Connection refused
```

This is with "0.0.0.0:1234" used in listenOptions, and NixOS firewall is disabled.
