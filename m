From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pysmi: 1.5.9 -> 1.5.10
Date: Sat, 12 Jul 2025 11:27:11 +0000
Message-ID: <383309.c3065099151@nixpkgs.nixlore.dev>
In-Reply-To: <383309@nixpkgs.nixlore.dev>
References: <383309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383309#issuecomment-3065099151
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383309`
Commit: `aec7733ebf636c13e2b8e093543941f99f09dd75`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.patator
- python312Packages.patator.dist
- routersploit
- routersploit.dist

  :white_check_mark: 20 packages built:

- blocksat-cli (python313Packages.blocksat-cli)
- blocksat-cli.dist (python313Packages.blocksat-cli.dist)
- glances
- glances.dist
- home-assistant-component-tests.brother
- home-assistant-component-tests.snmp
- python312Packages.blocksat-cli
- python312Packages.blocksat-cli.dist
- python312Packages.brother
- python312Packages.brother.dist
- python312Packages.pysmi
- python312Packages.pysmi.dist
- python312Packages.pysnmp
- python312Packages.pysnmp.dist
- python313Packages.brother
- python313Packages.brother.dist
- python313Packages.pysmi
- python313Packages.pysmi.dist
- python313Packages.pysnmp
- python313Packages.pysnmp.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- routersploit
- routersploit.dist

  :x: 14 packages failed to build:

- blocksat-cli (python313Packages.blocksat-cli)
- blocksat-cli.dist (python313Packages.blocksat-cli.dist)
- glances
- glances.dist
- python312Packages.blocksat-cli
- python312Packages.blocksat-cli.dist
- python312Packages.brother
- python312Packages.brother.dist
- python312Packages.pysnmp
- python312Packages.pysnmp.dist
- python313Packages.brother
- python313Packages.brother.dist
- python313Packages.pysnmp
- python313Packages.pysnmp.dist

  :white_check_mark: 4 packages built:

- python312Packages.pysmi
- python312Packages.pysmi.dist
- python313Packages.pysmi
- python313Packages.pysmi.dist

---

Error logs: `aarch64-darwin`

python312Packages.pysnmp
<pre>FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_get.py::test_v2_get - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_get.py::test_v2_get_no_access_object - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_get.py::test_v2_get_legacy_object - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_next.py::test_v2_next - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_set.py::test_v2_set - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/agent/ntforg/test_v3-inform.py::test_send_v3_inform - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1622: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_get.py::test_v2_get - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_get.py::test_v2_get_no_access_object - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_get.py::test_v2_get_legacy_object - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_next.py::test_v2_next - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_set.py::test_v2_set - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_none_none.py::test_usm_no_auth_no_priv - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_none_none.py::test_usm_no_auth_no_priv_wrong_user - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_aes256.py::test_usm_sha_aes256 - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_aes256.py::test_usm_sha_aes256_wrong_auth - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_aes256.py::test_usm_sha_aes256_wrong_user - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_none.py::test_usm_sha_none - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_none.py::test_usm_sha_none_wrong_auth - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_none.py::test_usm_sha_none_wrong_user - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
======== 22 failed, 15 passed, 98 deselected, 13625 warnings in 32.85s =========</pre>

python313Packages.pysnmp
<pre>FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_get.py::test_v2_get - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_get.py::test_v2_get_no_access_object - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_get.py::test_v2_get_legacy_object - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_next.py::test_v2_next - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v1arch/asyncio/manager/cmdgen/test_v1arch_v2c_set.py::test_v2_set - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/agent/ntforg/test_v3-inform.py::test_send_v3_inform - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1622: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_get.py::test_v2_get - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_get.py::test_v2_get_no_access_object - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_get.py::test_v2_get_legacy_object - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_next.py::test_v2_next - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v2c_set.py::test_v2_set - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_none_none.py::test_usm_no_auth_no_priv - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_none_none.py::test_usm_no_auth_no_priv_wrong_user - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_aes256.py::test_usm_sha_aes256 - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_aes256.py::test_usm_sha_aes256_wrong_auth - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_aes256.py::test_usm_sha_aes256_wrong_user - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_none.py::test_usm_sha_none - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_none.py::test_usm_sha_none_wrong_auth - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
FAILED tests/hlapi/v3arch/asyncio/manager/cmdgen/test_v3_usm_sha_none.py::test_usm_sha_none_wrong_user - pysnmp.error.PySnmpError: Bad IPv4/UDP transport address localhost@1611: [E...
======== 22 failed, 15 passed, 98 deselected, 13625 warnings in 32.29s =========</pre>

---

`python312Packages.patator` fails on master for x86_64--linux already.

Darwin failures look sandbox related.
