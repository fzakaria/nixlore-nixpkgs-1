From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.certbot-dns-linode: init at 2.11.0
Date: Sun, 10 Nov 2024 21:25:12 +0000
Message-ID: <331147.r2425855330@nixpkgs.nixlore.dev>
In-Reply-To: <331147@nixpkgs.nixlore.dev>
References: <331147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331147#pullrequestreview-2425855330
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests fail
```
==================================== ERRORS ====================================
_ ERROR collecting certbot-dns-linode/certbot_dns_linode/_internal/tests/dns_linode_test.py _
certbot_dns_linode/_internal/tests/dns_linode_test.py:11: in <module>
    from certbot.plugins import dns_test_common
/nix/store/mxsrq0lx57yfhcwx75268yaxacaifafk-python3.12-certbot-2.11.0/lib/python3.12/site-packages/certbot/plugins/dns_test_common.py:8: in <module>
    import josepy as jose
/nix/store/iimq2ascq1rq25pg2kin24c78ix2b9yh-python3.12-josepy-1.14.0/lib/python3.12/site-packages/josepy/__init__.py:40: in <module>
    from josepy.json_util import (
/nix/store/iimq2ascq1rq25pg2kin24c78ix2b9yh-python3.12-josepy-1.14.0/lib/python3.12/site-packages/josepy/json_util.py:26: in <module>
    from josepy import b64, errors, interfaces, util
/nix/store/iimq2ascq1rq25pg2kin24c78ix2b9yh-python3.12-josepy-1.14.0/lib/python3.12/site-packages/josepy/util.py:18: in <module>
    class ComparableX509:
/nix/store/iimq2ascq1rq25pg2kin24c78ix2b9yh-python3.12-josepy-1.14.0/lib/python3.12/site-packages/josepy/util.py:26: in ComparableX509
    def __init__(self, wrapped: Union[crypto.X509, crypto.X509Req]) -> None:
/nix/store/pll7q0yp0y9dkj90iv97q8dv045k9x8v-python3.12-cryptography-43.0.1/lib/python3.12/site-packages/cryptography/utils.py:70: in __getattr__
    warnings.warn(obj.message, obj.warning_class, stacklevel=2)
E   DeprecationWarning: CSR support in pyOpenSSL is deprecated. You should use the APIs in cryptography.
```
