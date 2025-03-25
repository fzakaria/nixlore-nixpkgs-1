From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Tue, 25 Mar 2025 15:00:19 +0000
Message-ID: <392426.c2751564641@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2751564641
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, one of the QR codes is _obviously_ different.
[regression.pdf](https://github.com/user-attachments/files/19450447/regression.pdf)
[regression2.pdf](https://github.com/user-attachments/files/19450449/regression2.pdf)
In this case, looking nearly—but not actually—identical to the first one on the same page. I wonder if it’s using a different mask for some reason. Need to check if the data is actually different.
