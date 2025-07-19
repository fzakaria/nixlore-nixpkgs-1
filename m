From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-pubsub: 2.30.0 -> 2.31.1
Date: Sat, 19 Jul 2025 16:13:41 +0000
Message-ID: <424827.c3092433479@nixpkgs.nixlore.dev>
In-Reply-To: <424827@nixpkgs.nixlore.dev>
References: <424827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424827#issuecomment-3092433479
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#424827](https://github.com/NixOS/nixpkgs/pull/424827)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424827  --package-regex google-cloud-pubsub`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16389451804

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- baserow
- baserow.dist

  :x: 7 packages failed to build:

- home-assistant-component-tests.nest
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist

  :white_check_mark: 117 packages built:

- authentik
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- glitchtip
- home-assistant-component-tests.google_pubsub
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.google-cloud-pubsub
- python312Packages.google-cloud-pubsub.dist
- python312Packages.google-nest-sdm
- python312Packages.google-nest-sdm.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-cloud-pubsub
- python313Packages.google-cloud-pubsub.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

home-assistant-component-tests.nest
<pre>INFO:homeassistant.loader:Loaded ffmpeg from homeassistant.components.ffmpeg
INFO:homeassistant.setup:Setting up ffmpeg
INFO:homeassistant.setup:Setting up nest
INFO:homeassistant.loader:Loaded camera from homeassistant.components.camera
INFO:homeassistant.setup:Setting up camera
INFO:homeassistant.components.camera:Setting up nest.camera
INFO:homeassistant.helpers.entity_registry:Registered new camera.nest entity: camera.front
------------------------------ Captured log call -------------------------------
2025-07-19 14:34:28.282 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded ffmpeg from homeassistant.components.ffmpeg
2025-07-19 14:34:28.288 INFO     MainThread homeassistant.setup:setup.py:393 Setting up ffmpeg
2025-07-19 14:34:28.380 INFO     MainThread homeassistant.setup:setup.py:393 Setting up nest
2025-07-19 14:34:28.391 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded camera from homeassistant.components.camera
2025-07-19 14:34:28.391 INFO     MainThread homeassistant.setup:setup.py:393 Setting up camera
2025-07-19 14:34:28.396 INFO     MainThread homeassistant.components.camera:entity_platform.py:367 Setting up nest.camera
2025-07-19 14:34:28.396 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new camera.nest entity: camera.front
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/nest/test_media_source.py::test_remove_stale_media[device_traits0-5] - AssertionError: assert not True
======================== 1 failed, 170 passed in 45.62s ========================</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- baserow
- baserow.dist

  :x: 10 packages failed to build:

- authentik
- home-assistant-component-tests.nest
- paperless-ngx
- paperless-ngx.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist

  :white_check_mark: 114 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- glitchtip
- home-assistant-component-tests.google_pubsub
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.google-cloud-pubsub
- python312Packages.google-cloud-pubsub.dist
- python312Packages.google-nest-sdm
- python312Packages.google-nest-sdm.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-cloud-pubsub
- python313Packages.google-cloud-pubsub.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

home-assistant-component-tests.nest
<pre>INFO:homeassistant.loader:Loaded ffmpeg from homeassistant.components.ffmpeg
INFO:homeassistant.setup:Setting up ffmpeg
INFO:homeassistant.setup:Setting up nest
INFO:homeassistant.loader:Loaded camera from homeassistant.components.camera
INFO:homeassistant.setup:Setting up camera
INFO:homeassistant.components.camera:Setting up nest.camera
INFO:homeassistant.helpers.entity_registry:Registered new camera.nest entity: camera.front
------------------------------ Captured log call -------------------------------
2025-07-19 15:51:32.497 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded ffmpeg from homeassistant.components.ffmpeg
2025-07-19 15:51:32.497 INFO     MainThread homeassistant.setup:setup.py:393 Setting up ffmpeg
2025-07-19 15:51:32.532 INFO     MainThread homeassistant.setup:setup.py:393 Setting up nest
2025-07-19 15:51:32.536 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded camera from homeassistant.components.camera
2025-07-19 15:51:32.536 INFO     MainThread homeassistant.setup:setup.py:393 Setting up camera
2025-07-19 15:51:32.540 INFO     MainThread homeassistant.components.camera:entity_platform.py:367 Setting up nest.camera
2025-07-19 15:51:32.540 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new camera.nest entity: camera.front
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/nest/test_media_source.py::test_remove_stale_media[device_traits0-5] - AssertionError: assert not True
======================== 1 failed, 170 passed in 23.52s ========================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- baserow
- baserow.dist

  :x: 6 packages failed to build:

- python312Packages.flower
- python312Packages.flower.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist

  :white_check_mark: 88 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.google-cloud-pubsub
- python312Packages.google-cloud-pubsub.dist
- python312Packages.google-nest-sdm
- python312Packages.google-nest-sdm.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.google-cloud-pubsub
- python313Packages.google-cloud-pubsub.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist

---

Error logs: `x86_64-darwin`

python312Packages.flower
<pre>E           PermissionError: [Errno 1] Operation not permitted

/nix/store/xsvbjhxw9k18ikwq9hfrdhwgjaf8fs35-python3.12-tornado-6.5.1/lib/python3.12/site-packages/tornado/iostream.py:1177: PermissionError
=============================== warnings summary ===============================
tests/unit/views/test_auth.py:62
  /nix/build/nix-build-python3.12-flower-2.0.1.drv-0/flower-2.0.1/tests/unit/views/test_auth.py:62: SyntaxWarning: invalid escape sequence '\.'
    self.assertFalse(authenticate(".*@corp\.example\.com", "attacker@corpZexample.com"))

tests/unit/api/test_tasks.py::AsyncApplyTests::test_async_apply_eta
  /nix/build/nix-build-python3.12-flower-2.0.1.drv-0/flower-2.0.1/tests/unit/api/test_tasks.py:51: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    tomorrow = datetime.utcnow() + timedelta(days=1)

tests/unit/api/test_tasks.py::AsyncApplyTests::test_async_apply_expires_datetime
  /nix/build/nix-build-python3.12-flower-2.0.1.drv-0/flower-2.0.1/tests/unit/api/test_tasks.py:82: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    tomorrow = datetime.utcnow() + timedelta(days=1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/api/test_auth.py::BasicAuthTests::test_auth - PermissionError: [Errno 1] Operation not permitted
============= 1 failed, 161 passed, 2 skipped, 3 warnings in 4.37s =============</pre>

python313Packages.flower
<pre>E           PermissionError: [Errno 1] Operation not permitted

/nix/store/fklwmm3rzlqiqk4jva0yiq2baqfivyca-python3.13-tornado-6.5.1/lib/python3.13/site-packages/tornado/iostream.py:1177: PermissionError
=============================== warnings summary ===============================
tests/unit/views/test_auth.py:62
  /nix/build/nix-build-python3.13-flower-2.0.1.drv-0/flower-2.0.1/tests/unit/views/test_auth.py:62: SyntaxWarning: invalid escape sequence '\.'
    self.assertFalse(authenticate(".*@corp\.example\.com", "attacker@corpZexample.com"))

tests/unit/api/test_tasks.py::AsyncApplyTests::test_async_apply_eta
  /nix/build/nix-build-python3.13-flower-2.0.1.drv-0/flower-2.0.1/tests/unit/api/test_tasks.py:51: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    tomorrow = datetime.utcnow() + timedelta(days=1)

tests/unit/api/test_tasks.py::AsyncApplyTests::test_async_apply_expires_datetime
  /nix/build/nix-build-python3.13-flower-2.0.1.drv-0/flower-2.0.1/tests/unit/api/test_tasks.py:82: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    tomorrow = datetime.utcnow() + timedelta(days=1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/api/test_auth.py::BasicAuthTests::test_auth - PermissionError: [Errno 1] Operation not permitted
============= 1 failed, 161 passed, 2 skipped, 3 warnings in 2.05s =============</pre>

python313Packages.google-nest-sdm
<pre>            headers[AUTHORIZATION_HEADER] = f"***"
        if not (url.startswith("http://") or url.startswith("https://")):
            url = f"{self._host}/{url}"
        _LOGGER.debug("request[%s]=%s", method, url)
        if method == "post" and "json" in kwargs:
            _LOGGER.debug("request[post json]=%s", kwargs["json"])
        try:
            return await self._request(method, url, headers=headers, **kwargs)
        except (ClientError, TimeoutError) as err:
>           raise ApiException(f"Error connecting to API: {err}") from err
E           google_nest_sdm.exceptions.ApiException: Error connecting to API: Cannot connect to host 127.0.0.1:49309 ssl:default [Operation not permitted]

google_nest_sdm/auth.py:143: ApiException
---------------------------- Captured stderr setup -----------------------------
2025-07-19 14:56:04.140 WARNING  aiodns:__init__.py:106 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. Falling back to socket state callback: Failed to initialize c-ares channel
------------------------------ Captured log setup ------------------------------
WARNING  aiodns:__init__.py:106 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. Falling back to socket state callback: Failed to initialize c-ares channel
=========================== short test summary info ============================
ERROR tests/test_event_media.py::test_clip_preview_lookup_failure[device_traits0] - google_nest_sdm.exceptions.ApiException: Error connecting to API: Cannot co...
================== 211 passed, 2 deselected, 1 error in 5.84s ==================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- baserow
- baserow.dist

  :white_check_mark: 94 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.google-cloud-pubsub
- python312Packages.google-cloud-pubsub.dist
- python312Packages.google-nest-sdm
- python312Packages.google-nest-sdm.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-cloud-pubsub
- python313Packages.google-cloud-pubsub.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
