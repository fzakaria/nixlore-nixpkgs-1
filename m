From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: fix metal support
Date: Thu, 24 Oct 2024 11:45:40 +0000
Message-ID: <350307.r2392221537@nixpkgs.nixlore.dev>
In-Reply-To: <350307@nixpkgs.nixlore.dev>
References: <350307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350307#pullrequestreview-2392221537
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Tested with [Phi-3-mini-4k-instruct-q4.gguf](https://huggingface.co/microsoft/Phi-3-mini-4k-instruct-gguf)

As seen in the video, the GPU gets fully utilized:


https://github.com/user-attachments/assets/88296382-5d32-49e2-a47c-ba83ad769e10

Reviewed-by: 4evy <4evy@users.noreply.github.com>
