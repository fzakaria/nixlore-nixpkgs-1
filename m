From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Fri, 30 May 2025 11:55:54 +0000
Message-ID: <411803.r2881122223@nixpkgs.nixlore.dev>
In-Reply-To: <411803@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#pullrequestreview-2881122223
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Until upstream manages to consistently update the version, this is a good solution for the version in the about page.

I wanted to say make it more dynamic by replacing the version (so r-ryantm can "always" update it even if they change the version), but you already did that, nice!

A follow-up or an improvement to this PR could be also fixing the version at the bottom left:

![image](https://github.com/user-attachments/assets/af9c4ace-9882-4bfa-b472-07fed5bea036)

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
