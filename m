From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add librist
Date: Mon, 04 Nov 2024 01:03:38 +0000
Message-ID: <353473.r2411996240@nixpkgs.nixlore.dev>
In-Reply-To: <353473@nixpkgs.nixlore.dev>
References: <353473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353473#pullrequestreview-2411996240
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds good to me then.

The only thing left is to target staging because this will cause a ton of rebuilds as mentioned previously. I confirmed that the merge-base is in staging already, so no rebases are necessary. I'll simply switch it over for you.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
