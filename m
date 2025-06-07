From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mnist: src is no longer available
Date: Sat, 07 Jun 2025 08:00:04 +0000
Message-ID: <414486.c2952133327@nixpkgs.nixlore.dev>
In-Reply-To: <414486@nixpkgs.nixlore.dev>
References: <414486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414486#issuecomment-2952133327
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yann LeCun moved the dataset to Hugging Face but in a different format ([announcement](https://x.com/ylecun/status/1861178764996079752), [HF dataset](https://huggingface.co/datasets/ylecun/mnist)).

I was able to find two mirrors which claim to have permission from Yann LeCun to host the original files:

- Common Visual Data Foundation: https://github.com/cvdfoundation/mnist
  - URL pattern: `https://storage.googleapis.com/cvdf-datasets/mnist/*`
- PyTorch: https://github.com/pytorch/vision/pull/3544
  - URL pattern: `https://ossci-datasets.s3.amazonaws.com/mnist/*`
