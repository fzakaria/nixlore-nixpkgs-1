From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: 0.22 -> 0.23
Date: Mon, 10 Feb 2025 12:07:57 +0000
Message-ID: <380455.c2647799265@nixpkgs.nixlore.dev>
In-Reply-To: <380455@nixpkgs.nixlore.dev>
References: <380455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380455#issuecomment-2647799265
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I tried this commit and new dashboard doesn't work for me:
```
➤ wivrn-dashboard
terminate called after throwing an instance of 'std::runtime_error'
  what():  Failed to load vulkan library!
[1]    76732 abort      wivrn-dashboard
```

I tried run it with `steam-run`, adding `VK_ICD_FILENAMES`, it doesn't work for me for some reason (Thou I have pretty specific system configuration).

But server seems to work fine.
