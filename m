From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Thu, 27 Feb 2025 20:22:55 +0000
Message-ID: <383904.c2689033473@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2689033473
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I restarted various services manually without effect, so I rebooted the machine for good measure. Lo and behold:

```
# nc -v 127.0.0.1 2375
localhost [127.0.0.1] 2375 (docker) open
```

As you can see, I also switched from 1234 to the typical Docker port 2375, but it worked with 1234 as well. I am a happy camper now, although I don't understand the need for a reboot. At times systemd seems like witchcraft to me. Thank you!
