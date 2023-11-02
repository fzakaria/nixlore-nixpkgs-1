From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: automatically maintain PR approval labels via a GH action
Date: Thu, 02 Nov 2023 17:16:19 +0000
Message-ID: <264633.c1791157539@nixpkgs.nixlore.dev>
In-Reply-To: <264633@nixpkgs.nixlore.dev>
References: <264633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264633#issuecomment-1791157539
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extremely confused by GH actions:
![image](https://github.com/NixOS/nixpkgs/assets/202798/ed97e957-7200-494d-a970-7bae77380f97)

But in the workflow:
```
issues: write
pull-requests: write
```

Could it be because this is a workflow from an unmerged pull request? Runs on my repo didn't have this problem, so I'm kind of unsure what could be causing it.
