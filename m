From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Mon, 07 Jul 2025 05:53:01 +0000
Message-ID: <420437.c3043562087@nixpkgs.nixlore.dev>
In-Reply-To: <420437@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#issuecomment-3043562087
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar error from `wacz --help`:
```
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/handyurl.py:37: SyntaxWarning: invalid escape sequence '\+'
  _RE_HAS_PROTOCOL = re.compile(b"^([a-zA-Z][a-zA-Z0-9\+\-\.]*):")
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/handyurl.py:100: SyntaxWarning: invalid escape sequence '\?'
  ^(([^:/?#]+):)?(//([^/?#]*))?([^?#]*)(\?([^#]*))?(#(.*))?
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/URLRegexTransformer.py:31: SyntaxWarning: invalid escape sequence '\('
  re.compile(b"^(.*/)(\((?:[a-z]\([0-9a-z]{24}\))+\)/)([^\?]+\.aspx.*)$", re.I),
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/GoogleURLCanonicalizer.py:168: SyntaxWarning: invalid escape sequence '\]'
  input, safe=b'''!"$&'()*+,-./:;<=>?@[\]^_`{|}~''').encode(
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/IAURLCanonicalizer.py:127: SyntaxWarning: invalid escape sequence '\d'
  _RE_WWWDIGITS = re.compile(b'www\d*\.')
Traceback (most recent call last):
  File "/nix/store/fm8z6yq209yy8af7f5jbhk530y401w0p-python3.13-wacz-0.5.0/bin/.wacz-wrapped", line 6, in <module>
    from wacz.main import main
  File "/nix/store/nzqprls72maf3sfsw4da8ac5krdwy56i-python3.12-wacz-0.5.0/lib/python3.12/site-packages/wacz/main.py", line 6, in <module>
    from wacz.validate import Validation, OUTDATED_WACZ
  File "/nix/store/nzqprls72maf3sfsw4da8ac5krdwy56i-python3.12-wacz-0.5.0/lib/python3.12/site-packages/wacz/validate.py", line 2, in <module>
    from frictionless import validate
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/__init__.py", line 1, in <module>
    from .actions import convert as convert
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/actions/__init__.py", line 1, in <module>
    from .convert import convert
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/actions/convert.py", line 7, in <module>
    from ..resource import Resource
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/resource/__init__.py", line 1, in <module>
    from .resource import Resource
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/resource/resource.py", line 10, in <module>
    from .. import errors, fields, helpers, settings
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/fields/__init__.py", line 1, in <module>
    from .any import AnyField as AnyField
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/fields/any.py", line 5, in <module>
    from ..schema import Field
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/schema/__init__.py", line 1, in <module>
    from .field import Field
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/schema/field.py", line 13, in <module>
    from ..system import system
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/system/__init__.py", line 1, in <module>
    from .adapter import Adapter
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/system/adapter.py", line 5, in <module>
    from . import models
  File "/nix/store/8wag4y4li7421xm0alrgddjqa1qcippz-python3.12-frictionless-5.18.1/lib/python3.12/site-packages/frictionless/system/models.py", line 3, in <module>
    from pydantic import BaseModel
  File "/nix/store/yfa601cjqc9wyf18yifzp8g3pp10a13r-python3.12-pydantic-2.11.4/lib/python3.12/site-packages/pydantic/__init__.py", line 5, in <module>
    from ._migration import getattr_migration
  File "/nix/store/yfa601cjqc9wyf18yifzp8g3pp10a13r-python3.12-pydantic-2.11.4/lib/python3.12/site-packages/pydantic/_migration.py", line 4, in <module>
    from .version import version_short
  File "/nix/store/yfa601cjqc9wyf18yifzp8g3pp10a13r-python3.12-pydantic-2.11.4/lib/python3.12/site-packages/pydantic/version.py", line 5, in <module>
    from pydantic_core import __version__ as __pydantic_core_version__
  File "/nix/store/6nfn6ch6gs58glnyxr4fp4bp10rd53vh-python3.12-pydantic-core-2.33.2/lib/python3.12/site-packages/pydantic_core/__init__.py", line 6, in <module>
    from ._pydantic_core import (
    ...<22 lines>...
    )
ModuleNotFoundError: No module named 'pydantic_core._pydantic_core'
```
