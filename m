From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Tue, 10 Jun 2025 22:59:56 +0000
Message-ID: <371556.c2960770631@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-2960770631
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps @SanferDsouza might have some suggestions on packaging this VPN app as well.

```
2025-06-10T14:44:33-05:00 ERROR: [400 Bad Request] failed during [ice config]: unexpected HTTP code
2025-06-10T14:44:33-05:00 ERROR: Tauri: Error while connecting teleport: Cant activate teleport
```

I have no clue how teleport vpn works. I can't find the error message in their repo https://github.com/gravitational/teleport. Might be wifiman specific. Seems like activation of some sort?
