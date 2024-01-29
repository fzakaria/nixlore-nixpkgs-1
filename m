From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvmetcfg: init at 0.1.0
Date: Mon, 29 Jan 2024 13:54:55 +0000
Message-ID: <284649.c1914743653@nixpkgs.nixlore.dev>
In-Reply-To: <284649@nixpkgs.nixlore.dev>
References: <284649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284649#issuecomment-1914743653
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest you wait a day or two, I'm gonna cut a release after adding a bit more validation (most likely today). I'll comment again once the release is out.

Thank you, I'm marking this as draft.
 
> Just curious, do you use it or plan to? Feedback is welcome. :)

I'm planning on replacing nbd with NVMEoF for a diskless build farm. It looks more promising and reliable! (nbd reconnect just don't work).
