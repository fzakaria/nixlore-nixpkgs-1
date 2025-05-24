From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylsqpack: 0.3.20 -> 0.3.22
Date: Sat, 24 May 2025 21:03:40 +0000
Message-ID: <407063.c2907020446@nixpkgs.nixlore.dev>
In-Reply-To: <407063@nixpkgs.nixlore.dev>
References: <407063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407063#issuecomment-2907020446
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407063`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_1

  :x: 12 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.elastic-apm
- python313Packages.elastic-apm.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 161 packages built:

- dep-scan
- dep-scan.dist
- dnsdiag
- dnsdiag.dist
- dyndnsc
- dyndnsc.dist
- linode-cli
- linode-cli.dist
- mitmproxy (python312Packages.mitmproxy)
- mitmproxy.dist (python312Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- netbox (netbox_4_2)
- python312Packages.aioprometheus
- python312Packages.aioprometheus.dist
- python312Packages.aioquic
- python312Packages.aioquic.dist
- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.cloudevents
- python312Packages.cloudevents.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.elastic-apm
- python312Packages.elastic-apm.dist
- python312Packages.entrance
- python312Packages.entrance-with-router-features
- python312Packages.entrance-with-router-features.dist
- python312Packages.entrance.dist
- python312Packages.functions-framework
- python312Packages.functions-framework.dist
- python312Packages.httpx-socks
- python312Packages.httpx-socks.dist
- python312Packages.hypercorn
- python312Packages.hypercorn.dist
- python312Packages.json-logging
- python312Packages.json-logging.dist
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.netbox-attachments
- python312Packages.netbox-attachments.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-contract
- python312Packages.netbox-contract.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.openapi3
- python312Packages.openapi3.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python312Packages.pylsqpack
- python312Packages.pylsqpack.dist
- python312Packages.quart
- python312Packages.quart-cors
- python312Packages.quart-cors.dist
- python312Packages.quart-schema
- python312Packages.quart-schema.dist
- python312Packages.quart.dist
- python312Packages.sanic
- python312Packages.sanic-auth
- python312Packages.sanic-auth.dist
- python312Packages.sanic-testing
- python312Packages.sanic-testing.dist
- python312Packages.sanic-testing.testsout
- python312Packages.sanic.dist
- python312Packages.slack-bolt
- python312Packages.slack-bolt.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python313Packages.aioprometheus
- python313Packages.aioprometheus.dist
- python313Packages.aioquic
- python313Packages.aioquic.dist
- python313Packages.cloudevents
- python313Packages.cloudevents.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.entrance
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.entrance.dist
- python313Packages.functions-framework
- python313Packages.functions-framework.dist
- python313Packages.httpx-socks
- python313Packages.httpx-socks.dist
- python313Packages.hypercorn
- python313Packages.hypercorn.dist
- python313Packages.json-logging
- python313Packages.json-logging.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.mitmproxy
- python313Packages.mitmproxy.dist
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
- python313Packages.openapi3
- python313Packages.openapi3.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pylsqpack
- python313Packages.pylsqpack.dist
- python313Packages.quart
- python313Packages.quart-cors
- python313Packages.quart-cors.dist
- python313Packages.quart-schema
- python313Packages.quart-schema.dist
- python313Packages.quart.dist
- python313Packages.sanic
- python313Packages.sanic-auth
- python313Packages.sanic-auth.dist
- python313Packages.sanic-testing
- python313Packages.sanic-testing.dist
- python313Packages.sanic-testing.testsout
- python313Packages.sanic.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
- searxng
- searxng.dist
- wapiti
- wapiti.dist
- xpra
- xpra.dist
