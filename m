From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-prometheus: 2.4.0 -> 2.4.0
Date: Thu, 19 Jun 2025 14:45:36 +0000
Message-ID: <418015.c2988375933@nixpkgs.nixlore.dev>
In-Reply-To: <418015@nixpkgs.nixlore.dev>
References: <418015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418015#issuecomment-2988375933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418015`
Commit: `7ecea9d514f6cf12354ec32deb93624f9c088ac1`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_1

  :x: 11 packages failed to build:

- python312Packages.netbox-attachments
- python312Packages.netbox-attachments.dist
- python312Packages.netbox-contract
- python312Packages.netbox-contract.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- tandoor-recipes

  :white_check_mark: 36 packages built:

- authentik
- glitchtip
- netbox (netbox_4_2)
- peering-manager
- python312Packages.django-prometheus
- python312Packages.django-prometheus.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.django-prometheus
- python313Packages.django-prometheus.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist

---

Error logs: `x86_64-linux`

python312Packages.netbox-attachments
<pre>Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: netbox_attachments
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/s18mc8b0fgdajkl1wkpqg8gxr18x0r3v-python3.12-netbox-attachments-7.2.0/lib/python3.12/site-packages/netbox_attachments/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/3as3i0d3nh5vc8fpv4ncv27as78l4ybh-netbox-4.2.9/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'</pre>

python312Packages.netbox-contract
<pre>Check whether the following modules can be imported: netbox_contract
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/5zbldyrx2yamyh84i1pqq0panivlhyn0-python3.12-netbox-contract-2.3.2/lib/python3.12/site-packages/netbox_contract/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/3as3i0d3nh5vc8fpv4ncv27as78l4ybh-netbox-4.2.9/opt/netbox/netbox/netbox/plugins/__init__.py", line 10, in <module>
    from netbox.search import register_search
  File "/nix/store/3as3i0d3nh5vc8fpv4ncv27as78l4ybh-netbox-4.2.9/opt/netbox/netbox/netbox/search/__init__.py", line 6, in <module>
    from netaddr import IPAddress, IPNetwork
ModuleNotFoundError: No module named 'netaddr'</pre>

python312Packages.netbox-floorplan-plugin
<pre>Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: netbox_floorplan
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/lg7fln92ms1i08h16bsd6fxhnp9qxn71-python3.12-netbox-floorplan-plugin-0.6.0/lib/python3.12/site-packages/netbox_floorplan/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/3as3i0d3nh5vc8fpv4ncv27as78l4ybh-netbox-4.2.9/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'</pre>

python312Packages.netbox-napalm-plugin
<pre>Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: netbox_napalm_plugin
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/5afkyf5k05nwjah061wcqh9klksmzxnd-python3.12-netbox-napalm-plugin-0.3.1/lib/python3.12/site-packages/netbox_napalm_plugin/__init__.py", line 8, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/3as3i0d3nh5vc8fpv4ncv27as78l4ybh-netbox-4.2.9/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'</pre>

python312Packages.netbox-topology-views
<pre>Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: netbox_topology_views
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/jhdn61aabazhnqr4jgd6g0g3whxagjz5-python3.12-netbox-topology-views-4.2.1/lib/python3.12/site-packages/netbox_topology_views/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/3as3i0d3nh5vc8fpv4ncv27as78l4ybh-netbox-4.2.9/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'</pre>
