From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 1.1.1 -> 2.0.2
Date: Tue, 17 Sep 2024 12:14:07 +0000
Message-ID: <342515.c2355555402@nixpkgs.nixlore.dev>
In-Reply-To: <342515@nixpkgs.nixlore.dev>
References: <342515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342515#issuecomment-2355555402
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/gqrsn8v42fjzlx1g206lsywlawrkm3dd-alpaca-2.0.2/share/Alpaca/alpaca/dialogs.py", line 328, in <lambda>
    file_dialog.open(self, None, lambda file_dialog, result: attach_file_response(self, file_dialog, result))
                                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gqrsn8v42fjzlx1g206lsywlawrkm3dd-alpaca-2.0.2/share/Alpaca/alpaca/dialogs.py", line 321, in attach_file_response
    if file_type == 'image' and not self.verify_if_image_can_be_used():
                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'AlpacaWindow' object has no attribute 'verify_if_image_can_be_used'
```
When trying to upload a file. This version should be skipped.
