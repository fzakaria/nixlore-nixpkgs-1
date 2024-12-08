From: "luxus" <luxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update aider
Date: Sun, 08 Dec 2024 21:59:45 +0000
Message-ID: <363275.c2526401550@nixpkgs.nixlore.dev>
In-Reply-To: <363275@nixpkgs.nixlore.dev>
References: <363275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363275#issuecomment-2526401550
X-GitHub-Login: luxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
litellm
Traceback (most recent call last):
  File "/nix/store/2nmykg5n74y3riv5py0iyvhxyxlc2ayj-python3.11-litellm-1.53.9/bin/.litellm-wrapped", line 6, in <module>
    from litellm import run_server
  File "/nix/store/vv006v2fs7jk6znk47xgzdr9dmyvh6dp-python3.12-litellm-1.53.9/lib/python3.12/site-packages/litellm/__init__.py", line 9, in <module>
    from litellm.llms.custom_httpx.http_handler import AsyncHTTPHandler, HTTPHandler
  File "/nix/store/vv006v2fs7jk6znk47xgzdr9dmyvh6dp-python3.12-litellm-1.53.9/lib/python3.12/site-packages/litellm/llms/custom_httpx/http_handler.py", line 10, in <module>
    from litellm.caching import InMemoryCache
  File "/nix/store/vv006v2fs7jk6znk47xgzdr9dmyvh6dp-python3.12-litellm-1.53.9/lib/python3.12/site-packages/litellm/caching/__init__.py", line 1, in <module>
    from .caching import Cache, LiteLLMCacheType
  File "/nix/store/vv006v2fs7jk6znk47xgzdr9dmyvh6dp-python3.12-litellm-1.53.9/lib/python3.12/site-packages/litellm/caching/caching.py", line 22, in <module>
    from openai.types.audio.transcription_create_params import TranscriptionCreateParams
  File "/nix/store/1kc7r0m32d634pslwasrck02v7aqbpln-python3.12-openai-1.56.1/lib/python3.12/site-packages/openai/__init__.py", line 8, in <module>
    from . import types
  File "/nix/store/1kc7r0m32d634pslwasrck02v7aqbpln-python3.12-openai-1.56.1/lib/python3.12/site-packages/openai/types/__init__.py", line 5, in <module>
    from .batch import Batch as Batch
  File "/nix/store/1kc7r0m32d634pslwasrck02v7aqbpln-python3.12-openai-1.56.1/lib/python3.12/site-packages/openai/types/batch.py", line 7, in <module>
    from .._models import BaseModel
  File "/nix/store/1kc7r0m32d634pslwasrck02v7aqbpln-python3.12-openai-1.56.1/lib/python3.12/site-packages/openai/_models.py", line 24, in <module>
    from pydantic.fields import FieldInfo
  File "/nix/store/shsz3hpyc0zfivd3kslx5zpas1d3gsci-python3.12-pydantic-2.9.2/lib/python3.12/site-packages/pydantic/fields.py", line 17, in <module>
    from pydantic_core import PydanticUndefined
  File "/nix/store/hns2sknhszq1y8105g97y5b6yffvvrfw-python3.12-pydantic-core-2.23.4/lib/python3.12/site-packages/pydantic_core/__init__.py", line 6, in <module>
    from ._pydantic_core import (
ModuleNotFoundError: No module named 'pydantic_core._pydantic_core
```
