From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klog-time-tracker: init at 6.2
Date: Thu, 30 Nov 2023 22:04:18 +0000
Message-ID: <270583.c1834635061@nixpkgs.nixlore.dev>
In-Reply-To: <270583@nixpkgs.nixlore.dev>
References: <270583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270583#issuecomment-1834635061
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I'm uncertain of whether `pname` should be "klog" (matches upstream) or "klog-time-tracker" (avoids naming conflicts with another package of the same name.
> 
> And the same question for the by-name path.

Since there is another package with the same name, the new one should change somehow.

So you can name both `klog-time-tracker`
