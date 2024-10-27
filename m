From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scx: init at 1.0.5
Date: Sun, 27 Oct 2024 20:50:45 +0000
Message-ID: <351746.c2440170804@nixpkgs.nixlore.dev>
In-Reply-To: <351746@nixpkgs.nixlore.dev>
References: <351746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351746#issuecomment-2440170804
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One question you can switch system76-scheduler (CFS) to SCX (BPF) ?

As far as I understand, System76 adjusts Linux CPU scheduler depending on battery level and workload.

Whereas scx is a userspace CPU scheduler with a different concept than System76-scheduler. They are not compatible with each other (I could be wrong though)

You need to keep only one enabled at a time.
