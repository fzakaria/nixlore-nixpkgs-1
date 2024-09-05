From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protobuf: protobuf_25 -> protobuf_28
Date: Thu, 05 Sep 2024 16:53:15 +0000
Message-ID: <338885.c2332214331@nixpkgs.nixlore.dev>
In-Reply-To: <338885@nixpkgs.nixlore.dev>
References: <338885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338885#issuecomment-2332214331
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I was able to build and run `nix-cuda-test` (https://github.com/connorbaker/nix-cuda-test):
>
> ```console
> Seed set to 42
> Using bfloat16 Automatic Mixed Precision (AMP)
> GPU available: True (cuda), used: True
> TPU available: False, using: 0 TPU cores
> HPU available: False, using: 0 HPUs
> Files already downloaded and verified
> Files already downloaded and verified
> LOCAL_RANK: 0 - CUDA_VISIBLE_DEVICES: [0]
> 
>   | Name      | Type             | Params | Mode 
> -------------------------------------------------------
> 0 | criterion | CrossEntropyLoss | 0      | train
> 1 | model     | ViT              | 86.3 M | train
> -------------------------------------------------------
> 86.3 M    Trainable params
> 0         Non-trainable params
> 86.3 M    Total params
> 345.317   Total estimated model params size (MB)
> 130       Modules in train mode
> 0         Modules in eval mode
> Epoch 9: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:26<00:00,  9.07it/s, v_num=9, train_loss=2.350, val_loss=2.330]`Trainer.fit` stopped: `max_epochs=10` reached.                                                                                                                                                                                                                
> Epoch 9: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:28<00:00,  8.83it/s, v_num=9, train_loss=2.350, val_loss=2.330]
> ```
>
> So that's a good sign.

Thanks for testing @ConnorBaker !

@SuperSandro2000, any remaining blocker/assertion before merging this ?
