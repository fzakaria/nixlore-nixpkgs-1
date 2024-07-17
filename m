From: "hacklschorsch" <hacklschorsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] gitlab: 17.1.1 -> 17.1.2
Date: Wed, 17 Jul 2024 13:15:15 +0000
Message-ID: <327688.c2233299312@nixpkgs.nixlore.dev>
In-Reply-To: <327688@nixpkgs.nixlore.dev>
References: <327688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327688#issuecomment-2233299312
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there room for automation left maybe to speed the bugfix release process up for the gitlab package in the future?  The most critical issue in 17.1.2 has a 9.8 CVSS score, and the fix was released a full week ago (Per the [release announcement](https://about.gitlab.com/releases/2024/07/10/patch-release-gitlab-17-1-2-released/)).

When I deployed upgraded nixpkgs six days ago, hoping to get GitLab 17.1.2, I was greeted by a [big fat warning](https://github.com/user-attachments/assets/9f4488b9-b7c7-4f94-96b8-5bae492fb63b "Screenshot 2024-07-11 165442") when logging into GitLab the first time that 17.1.2 is out and I should get it.
