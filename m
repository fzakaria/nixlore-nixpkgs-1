From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxslim: init at 0.1.51
Date: Mon, 05 May 2025 11:09:07 +0000
Message-ID: <404222.c2850654698@nixpkgs.nixlore.dev>
In-Reply-To: <404222@nixpkgs.nixlore.dev>
References: <404222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404222#issuecomment-2850654698
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 
> Traceback (most recent call last):
> 
>   File "/nix/store/4any9q37ylwvv79fc1lc98ayclwh50fw-python3.12-onnxslim-0.1.51/bin/.onnxslim-wrapped", line 6, in <module>
> 
>     from onnxslim.cli import main
> 
>   File "/nix/store/x7wwcszj23ikwcfskks39542rfkj4q39-python3.13-onnxslim-0.1.51/lib/python3.13/site-packages/onnxslim/__init__.py", line 4, in <module>
> 
>     from onnxslim.cli import slim
> 
>   File "/nix/store/x7wwcszj23ikwcfskks39542rfkj4q39-python3.13-onnxslim-0.1.51/lib/python3.13/site-packages/onnxslim/cli/__init__.py", line 1, in <module>
> 
>     from onnxslim.cli._main import main, slim
> 
>   File "/nix/store/x7wwcszj23ikwcfskks39542rfkj4q39-python3.13-onnxslim-0.1.51/lib/python3.13/site-packages/onnxslim/cli/_main.py", line 3, in <module>
> 
>     import onnx
> 
>   File "/nix/store/yydj3mszqwm6clngv7alvd6b1whb3fks-python3.13-onnx-1.17.0/lib/python3.13/site-packages/onnx/__init__.py", line 77, in <module>
> 
>     from onnx.onnx_cpp2py_export import ONNX_ML
> 
> ImportError: cannot import name 'ONNX_ML' from 'onnx.onnx_cpp2py_export' (unknown location)
> 
> ```
Are you trying it out already? I was using it converting PyTorch model to onnx. There indeed might be something missing for other converters
