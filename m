From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed editor ldconfig issue
Date: Tue, 03 Dec 2024 11:01:15 +0000
Message-ID: <350810.c2514226351@nixpkgs.nixlore.dev>
In-Reply-To: <350810@nixpkgs.nixlore.dev>
References: <350810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350810#issuecomment-2514226351
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm. I had been using `zed-editor` from unstable. A couple of weeks ago it started showing the gl-errors and would no longer start. After updating yesterday it shows the `bwrap: Creating new namespace failed: nesting depth or /proc/sys/user/max_*_namespaces exceeded (ENOSPC)`, without opening up. Did anyone ever get it to start recently?

Working fine on both NixOS 24.11 and on unstable:

![Screenshot from 2024-12-03 11-58-39](https://github.com/user-attachments/assets/80b19750-cb6c-41c4-9d64-2e9b6a130fdd)
![Screenshot from 2024-12-03 12-00-14](https://github.com/user-attachments/assets/00e4f5f1-d41f-4663-a7f2-c2016c31b8c0)
