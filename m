From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: Migrate and refactor
Date: Sat, 03 May 2025 14:25:32 +0000
Message-ID: <402696.c2848649852@nixpkgs.nixlore.dev>
In-Reply-To: <402696@nixpkgs.nixlore.dev>
References: <402696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402696#issuecomment-2848649852
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @guylamar2006, the diff looks good.
However, your 7-commit history is not ideal. Also, commits are not atomic (some of them temporarily break the package).

I would recommend you squashing your commits to leave only two:
![image](https://github.com/user-attachments/assets/f0444838-be60-408f-9c3e-4b095e5a8b74)
